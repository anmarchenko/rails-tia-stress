# frozen_string_literal: true

module WorkloadPaths
  class Path1694
    INDEX = 1694
    MODEL_OFFSETS = [33, 25, 93, 20, 89, 122, 6, 198].freeze
    SALT = 50747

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
