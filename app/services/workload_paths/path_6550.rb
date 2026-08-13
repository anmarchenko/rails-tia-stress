# frozen_string_literal: true

module WorkloadPaths
  class Path6550
    INDEX = 6550
    MODEL_OFFSETS = [78, 73, 149, 72, 21, 133, 8, 44].freeze
    SALT = 91648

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
