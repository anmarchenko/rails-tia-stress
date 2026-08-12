# frozen_string_literal: true

module WorkloadPaths
  class Path2640
    INDEX = 2640
    MODEL_OFFSETS = [42, 25, 165, 55, 47, 133, 39, 191, 20, 139, 179, 125].freeze
    SALT = 62004
    SHIFT = 19
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2640-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
