# frozen_string_literal: true

module WorkloadPaths
  class Path2469
    INDEX = 2469
    MODEL_OFFSETS = [185, 126, 168, 198, 184, 41, 6, 155, 68, 170, 157, 125].freeze
    SALT = 35487
    SHIFT = 2
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2469-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
