# frozen_string_literal: true

module WorkloadPaths
  class Path6270
    INDEX = 6270
    MODEL_OFFSETS = [190, 59, 57, 191, 69, 53, 52, 95, 68, 177, 0].freeze
    SALT = 20562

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
