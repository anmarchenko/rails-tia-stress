# frozen_string_literal: true

module WorkloadPaths
  class Path6781
    INDEX = 6781
    MODEL_OFFSETS = [82, 39, 65, 90, 170, 154, 48, 180].freeze
    SALT = 40098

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
