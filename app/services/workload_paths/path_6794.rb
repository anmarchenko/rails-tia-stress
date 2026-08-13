# frozen_string_literal: true

module WorkloadPaths
  class Path6794
    INDEX = 6794
    MODEL_OFFSETS = [125, 169, 13, 140, 21, 150, 182, 193, 49, 177, 76].freeze
    SALT = 22014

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
