# frozen_string_literal: true

module WorkloadPaths
  class Path5807
    INDEX = 5807
    MODEL_OFFSETS = [143, 40, 69, 199, 158, 6, 12, 156, 93, 9].freeze
    SALT = 49429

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
