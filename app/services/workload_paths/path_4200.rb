# frozen_string_literal: true

module WorkloadPaths
  class Path4200
    INDEX = 4200
    MODEL_OFFSETS = [155, 139, 69, 29, 199, 25, 87, 16, 132].freeze
    SALT = 84789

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
