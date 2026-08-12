# frozen_string_literal: true

module WorkloadPaths
  class Path3291
    INDEX = 3291
    MODEL_OFFSETS = [18, 44, 114, 46, 99, 177, 62, 96, 90, 185, 167, 181].freeze
    SALT = 89560
    SHIFT = 13
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3291-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
