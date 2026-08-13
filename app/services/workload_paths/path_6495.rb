# frozen_string_literal: true

module WorkloadPaths
  class Path6495
    INDEX = 6495
    MODEL_OFFSETS = [176, 183, 123, 161, 22, 94, 162, 170].freeze
    SALT = 89663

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
