# frozen_string_literal: true

module WorkloadPaths
  class Path6479
    INDEX = 6479
    MODEL_OFFSETS = [78, 176, 66, 159, 153, 61, 77, 136, 110, 183, 187].freeze
    SALT = 57802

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
