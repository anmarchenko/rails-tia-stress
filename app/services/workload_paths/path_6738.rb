# frozen_string_literal: true

module WorkloadPaths
  class Path6738
    INDEX = 6738
    MODEL_OFFSETS = [185, 93, 31, 137, 194].freeze
    SALT = 38287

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
