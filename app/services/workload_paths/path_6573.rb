# frozen_string_literal: true

module WorkloadPaths
  class Path6573
    INDEX = 6573
    MODEL_OFFSETS = [0, 46, 24, 129, 139, 172, 29, 138, 92, 10, 13, 40].freeze
    SALT = 86785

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
