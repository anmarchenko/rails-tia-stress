# frozen_string_literal: true

module WorkloadPaths
  class Path5658
    INDEX = 5658
    MODEL_OFFSETS = [66, 57, 31, 101, 9, 89, 69].freeze
    SALT = 40556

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
