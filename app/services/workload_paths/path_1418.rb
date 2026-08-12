# frozen_string_literal: true

module WorkloadPaths
  class Path1418
    INDEX = 1418
    MODEL_OFFSETS = [138, 185, 60, 52, 199, 83, 128, 72, 192, 104, 17].freeze
    SALT = 15941
    SHIFT = 9
    WINDOW = 5
    CHUNK = 4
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1418-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
