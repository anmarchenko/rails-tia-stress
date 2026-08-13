# frozen_string_literal: true

module WorkloadPaths
  class Path0581
    INDEX = 581
    MODEL_OFFSETS = [180, 2, 113, 176, 105, 88, 138, 33, 139, 124, 174].freeze
    SALT = 29810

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
