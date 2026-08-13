# frozen_string_literal: true

module WorkloadPaths
  class Path6274
    INDEX = 6274
    MODEL_OFFSETS = [2, 73, 199, 162, 128, 170, 14, 56, 126, 118].freeze
    SALT = 71639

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
