# frozen_string_literal: true

module WorkloadPaths
  class Path6756
    INDEX = 6756
    MODEL_OFFSETS = [85, 106, 14, 44, 74, 148, 108, 155, 170, 127].freeze
    SALT = 95081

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
