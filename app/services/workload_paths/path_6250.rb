# frozen_string_literal: true

module WorkloadPaths
  class Path6250
    INDEX = 6250
    MODEL_OFFSETS = [102, 49, 26, 72, 180].freeze
    SALT = 42971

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
