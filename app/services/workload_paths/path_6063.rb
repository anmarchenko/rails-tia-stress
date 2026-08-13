# frozen_string_literal: true

module WorkloadPaths
  class Path6063
    INDEX = 6063
    MODEL_OFFSETS = [178, 54, 129, 160, 183, 161, 63, 162, 62, 157, 193, 175].freeze
    SALT = 93241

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
