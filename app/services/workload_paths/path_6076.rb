# frozen_string_literal: true

module WorkloadPaths
  class Path6076
    INDEX = 6076
    MODEL_OFFSETS = [72, 92, 129, 75, 31, 69].freeze
    SALT = 20379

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
