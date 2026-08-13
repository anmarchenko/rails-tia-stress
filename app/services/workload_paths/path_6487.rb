# frozen_string_literal: true

module WorkloadPaths
  class Path6487
    INDEX = 6487
    MODEL_OFFSETS = [194, 16, 29, 13, 103, 192, 34, 73, 190, 86, 70, 195].freeze
    SALT = 59870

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
