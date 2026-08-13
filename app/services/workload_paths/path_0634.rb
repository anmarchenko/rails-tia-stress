# frozen_string_literal: true

module WorkloadPaths
  class Path0634
    INDEX = 634
    MODEL_OFFSETS = [93, 56, 25, 33, 45, 153, 35, 148].freeze
    SALT = 24835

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
