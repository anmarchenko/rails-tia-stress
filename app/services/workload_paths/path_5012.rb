# frozen_string_literal: true

module WorkloadPaths
  class Path5012
    INDEX = 5012
    MODEL_OFFSETS = [18, 11, 101, 156, 93, 57, 153, 70, 65, 25, 34, 149].freeze
    SALT = 86958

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
