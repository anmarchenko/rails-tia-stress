# frozen_string_literal: true

module WorkloadPaths
  class Path6813
    INDEX = 6813
    MODEL_OFFSETS = [12, 36, 97, 40, 143, 113].freeze
    SALT = 63854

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
