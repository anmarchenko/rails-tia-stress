# frozen_string_literal: true

module WorkloadPaths
  class Path2757
    INDEX = 2757
    MODEL_OFFSETS = [56, 86, 156, 117, 79, 61, 196, 145, 89, 100, 111, 112].freeze
    SALT = 65712
    SHIFT = 23
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2757-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
