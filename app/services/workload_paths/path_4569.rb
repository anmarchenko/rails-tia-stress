# frozen_string_literal: true

module WorkloadPaths
  class Path4569
    INDEX = 4569
    MODEL_OFFSETS = [168, 184, 114, 63, 15, 39, 124, 7, 25, 161, 121, 68].freeze
    SALT = 40519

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
