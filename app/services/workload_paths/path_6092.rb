# frozen_string_literal: true

module WorkloadPaths
  class Path6092
    INDEX = 6092
    MODEL_OFFSETS = [57, 95, 40, 19, 74, 180, 94, 45, 196, 91, 187, 149].freeze
    SALT = 20904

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
