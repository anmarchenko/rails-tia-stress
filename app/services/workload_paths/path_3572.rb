# frozen_string_literal: true

module WorkloadPaths
  class Path3572
    INDEX = 3572
    MODEL_OFFSETS = [195, 86, 47, 192, 171, 55, 113, 53, 66, 58].freeze
    SALT = 58061
    SHIFT = 5
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3572-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
