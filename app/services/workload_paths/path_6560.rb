# frozen_string_literal: true

module WorkloadPaths
  class Path6560
    INDEX = 6560
    MODEL_OFFSETS = [12, 165, 41, 143, 192, 80, 49, 74, 141, 92, 67, 159].freeze
    SALT = 66676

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
