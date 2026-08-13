# frozen_string_literal: true

module WorkloadPaths
  class Path4598
    INDEX = 4598
    MODEL_OFFSETS = [85, 36, 31, 10, 26, 57, 197].freeze
    SALT = 24950

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
