# frozen_string_literal: true

module WorkloadPaths
  class Path6920
    INDEX = 6920
    MODEL_OFFSETS = [174, 196, 171, 119, 166, 27].freeze
    SALT = 21486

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
