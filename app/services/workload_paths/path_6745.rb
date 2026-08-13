# frozen_string_literal: true

module WorkloadPaths
  class Path6745
    INDEX = 6745
    MODEL_OFFSETS = [173, 169, 47, 147, 162, 44, 86, 144, 87, 89, 145].freeze
    SALT = 47791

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
