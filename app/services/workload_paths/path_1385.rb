# frozen_string_literal: true

module WorkloadPaths
  class Path1385
    INDEX = 1385
    MODEL_OFFSETS = [111, 166, 85, 196, 92, 75, 148, 184, 68, 188].freeze
    SALT = 99568
    SHIFT = 4
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1385-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
