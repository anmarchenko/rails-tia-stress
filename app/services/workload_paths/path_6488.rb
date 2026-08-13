# frozen_string_literal: true

module WorkloadPaths
  class Path6488
    INDEX = 6488
    MODEL_OFFSETS = [35, 181, 87, 69, 13, 142, 152, 194, 62].freeze
    SALT = 27071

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
