# frozen_string_literal: true

module WorkloadPaths
  class Path5452
    INDEX = 5452
    MODEL_OFFSETS = [100, 68, 51, 147, 55, 130, 132, 186, 152, 97, 143].freeze
    SALT = 92531
    SHIFT = 5
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5452-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
