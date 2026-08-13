# frozen_string_literal: true

module WorkloadPaths
  class Path6300
    INDEX = 6300
    MODEL_OFFSETS = [108, 188, 195, 124, 65, 60, 99].freeze
    SALT = 52251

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
