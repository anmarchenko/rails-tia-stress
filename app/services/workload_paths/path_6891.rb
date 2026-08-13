# frozen_string_literal: true

module WorkloadPaths
  class Path6891
    INDEX = 6891
    MODEL_OFFSETS = [84, 3, 53, 161, 133, 65, 114, 90, 106].freeze
    SALT = 68804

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
