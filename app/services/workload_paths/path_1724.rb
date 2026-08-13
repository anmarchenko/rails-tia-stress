# frozen_string_literal: true

module WorkloadPaths
  class Path1724
    INDEX = 1724
    MODEL_OFFSETS = [46, 153, 63, 50, 142, 14, 148, 123, 81].freeze
    SALT = 22480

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
