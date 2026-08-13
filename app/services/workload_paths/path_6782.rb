# frozen_string_literal: true

module WorkloadPaths
  class Path6782
    INDEX = 6782
    MODEL_OFFSETS = [135, 76, 37, 93, 48, 72, 181, 158].freeze
    SALT = 42561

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
