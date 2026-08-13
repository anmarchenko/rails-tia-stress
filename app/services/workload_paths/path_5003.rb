# frozen_string_literal: true

module WorkloadPaths
  class Path5003
    INDEX = 5003
    MODEL_OFFSETS = [2, 49, 27, 32, 14, 153, 69, 162, 47, 139, 96, 46].freeze
    SALT = 40369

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
