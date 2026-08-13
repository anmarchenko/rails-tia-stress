# frozen_string_literal: true

module WorkloadPaths
  class Path1872
    INDEX = 1872
    MODEL_OFFSETS = [149, 80, 102, 122, 40, 17, 3, 108, 155, 135, 71, 175].freeze
    SALT = 23125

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
