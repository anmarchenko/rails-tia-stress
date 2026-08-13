# frozen_string_literal: true

module WorkloadPaths
  class Path6045
    INDEX = 6045
    MODEL_OFFSETS = [158, 5, 114, 60, 163, 44].freeze
    SALT = 54455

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
