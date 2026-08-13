# frozen_string_literal: true

module WorkloadPaths
  class Path6991
    INDEX = 6991
    MODEL_OFFSETS = [32, 17, 2, 22, 14, 71, 41, 190, 47].freeze
    SALT = 69206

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
