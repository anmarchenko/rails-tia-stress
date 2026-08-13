# frozen_string_literal: true

module WorkloadPaths
  class Path6919
    INDEX = 6919
    MODEL_OFFSETS = [44, 118, 121, 64, 179, 2, 3, 162, 53, 167, 164, 39].freeze
    SALT = 87603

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
