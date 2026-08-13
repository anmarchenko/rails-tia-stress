# frozen_string_literal: true

module WorkloadPaths
  class Path6494
    INDEX = 6494
    MODEL_OFFSETS = [85, 15, 26, 5, 141, 93, 108, 77, 196, 189].freeze
    SALT = 40771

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
