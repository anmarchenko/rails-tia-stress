# frozen_string_literal: true

module WorkloadPaths
  class Path6439
    INDEX = 6439
    MODEL_OFFSETS = [162, 38, 40, 137, 95, 185, 188, 7, 151, 98].freeze
    SALT = 69059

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
