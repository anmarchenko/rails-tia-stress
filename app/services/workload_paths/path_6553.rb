# frozen_string_literal: true

module WorkloadPaths
  class Path6553
    INDEX = 6553
    MODEL_OFFSETS = [152, 52, 108, 198, 196, 36, 91, 163, 160, 174, 134].freeze
    SALT = 98955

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
