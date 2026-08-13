# frozen_string_literal: true

module WorkloadPaths
  class Path6480
    INDEX = 6480
    MODEL_OFFSETS = [160, 134, 89, 136, 165, 142, 149, 168, 195, 87, 79].freeze
    SALT = 89872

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
