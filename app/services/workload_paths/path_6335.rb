# frozen_string_literal: true

module WorkloadPaths
  class Path6335
    INDEX = 6335
    MODEL_OFFSETS = [168, 191, 151, 134, 59, 128, 127, 25, 90, 16].freeze
    SALT = 86555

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
