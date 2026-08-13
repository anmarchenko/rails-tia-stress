# frozen_string_literal: true

module WorkloadPaths
  class Path4648
    INDEX = 4648
    MODEL_OFFSETS = [87, 142, 9, 47, 89, 39, 153, 192, 170].freeze
    SALT = 37555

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
